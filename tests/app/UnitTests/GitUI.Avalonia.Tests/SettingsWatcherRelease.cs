using System.Reflection;
using GitCommands.Settings;
using GitCommands.Utils;

namespace GitExtensionsTests;

/// <summary>
/// Stops the settings-file watchers under a directory before a test deletes it.
/// </summary>
/// <remarks>
/// Every repository a test opens creates cached settings files (<see cref="FileSettingsCache"/>), each with a
/// <see cref="FileSystemWatcher"/> on the repository directory. On Linux a watcher owns an inotify instance and a thread
/// blocked in <c>read</c>. When the watched directory is deleted the kernel removes the watch, no further event ever
/// wakes that thread, and the instance is never closed: not by <c>Dispose</c>, not by the finalizer. A test run
/// therefore piled up thousands of inotify instances (the per-user limit is 128 on a typical desktop). Disposing the
/// caches while the directory still exists releases the instance cleanly.
/// </remarks>
internal static class SettingsWatcherRelease
{
    private static readonly FieldInfo CacheMap = typeof(WeakRefCache).GetField("_weakMap", BindingFlags.Instance | BindingFlags.NonPublic)
        ?? throw new MissingFieldException(nameof(WeakRefCache), "_weakMap");

    private static readonly FieldInfo CacheLock = typeof(WeakRefCache).GetField("_weakMapLock", BindingFlags.Instance | BindingFlags.NonPublic)
        ?? throw new MissingFieldException(nameof(WeakRefCache), "_weakMapLock");

    public static void DisposeCachesUnder(string directory)
    {
        if (!OperatingSystem.IsLinux())
        {
            return;
        }

        string prefix = Path.GetFullPath(directory).TrimEnd(Path.DirectorySeparatorChar) + Path.DirectorySeparatorChar;
        List<FileSettingsCache> caches = [];
        Lock gate = (Lock)CacheLock.GetValue(WeakRefCache.Default)!;
        using (gate.EnterScope())
        {
            foreach (WeakReference reference in ((Dictionary<string, WeakReference>)CacheMap.GetValue(WeakRefCache.Default)!).Values)
            {
                if (reference.Target is FileSettingsCache cache
                    && Path.GetFullPath(cache.SettingsFilePath).StartsWith(prefix, StringComparison.Ordinal))
                {
                    caches.Add(cache);
                }
            }
        }

        foreach (FileSettingsCache cache in caches)
        {
            cache.Dispose();
        }
    }
}

package com.prismraw.camera;

/** Host-side test. Compile against either the previous or current LaunchPolicy.java. */
public final class FeedProbe {
    public static void main(String[] args) {
        String version = args[0];
        String[] oldVersions = {"6.4.3", "7.3.0", "8.0.0", "8.4.8", "8.6.0", "8.7.5", "10.0.3", "10.1", "10.9", "11.2.0"};
        for (String installed : oldVersions) {
            if (!LaunchPolicy.update(installed, version)) {
                throw new AssertionError("No update from " + installed + " to " + version);
            }
        }
        for (String installed : new String[]{"11.3", "11.3.0", "11.3.1", "11.4.0", "12.0.0"}) {
            if (LaunchPolicy.update(installed, version)) {
                throw new AssertionError("Unexpected prompt on " + installed);
            }
        }
        System.out.println("PASS " + version + " from " + LaunchPolicy.FEED + " or " + LaunchPolicy.MIRROR);
    }
}

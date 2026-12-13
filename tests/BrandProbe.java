package com.prismraw.camera;

import java.lang.reflect.Method;

public final class BrandProbe {
    public static void main(String[] args) throws Exception {
        Method update = Class.forName("com.prismraw.camera.LaunchPolicy")
            .getDeclaredMethod("update", String.class, String.class);
        update.setAccessible(true);
        String[][] cases = {
            {"10.0.3", "10.1", "true"}, {"10.1", "10.1.0", "false"},
            {"10.1", "10.1.1", "true"}, {"10.1", "10.2", "true"},
            {"10.1", "10.0.3", "false"}, {"10.1", "10.1", "false"},
            {"10.1-beta", "10.1.1-beta", "true"}, {"10.1", "10.1.1.0", "false"},
            {"10.1", "10.01a", "false"}, {"10.1.9", "10.1.10", "true"},
            {"10.1", "11", "false"}, {"10.1", null, "false"}
        };
        for (String[] c : cases) {
            if (!c[2].equals(update.invoke(null, c[0], c[1]).toString()))
                throw new AssertionError(c[0] + " to " + c[1]);
        }
        System.out.println("PASS " + cases.length + " version comparisons");
    }
}

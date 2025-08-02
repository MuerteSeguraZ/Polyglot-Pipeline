import java.nio.file.*;
import java.util.*;
import com.fasterxml.jackson.databind.*;

public class Transform {
    public static void main(String[] args) throws Exception {
        ObjectMapper mapper = new ObjectMapper();
        List<Map<String, Object>> data = mapper.readValue(Paths.get("../out_stage1.json").toFile(), List.class);

        for (Map<String, Object> person : data)
            person.put("age", (int)person.get("age") + 1);

        mapper.writeValue(Paths.get("../out_stage2.json").toFile(), data);
    }
}

using UserManagementAPI.Models;

namespace UserManagementAPI.Data
{
    public static class UserRepository
    {
        private static List<User> users = new();
        private static int nextId = 1;

        public static List<User> GetAll() => users;

        public static User GetById(int id) => users.FirstOrDefault(u => u.Id == id);

        public static User Add(User user)
        {
            user.Id = nextId++;
            users.Add(user);
            return user;
        }

        public static void Update(User user)
        {
            var index = users.FindIndex(u => u.Id == user.Id);
            if (index != -1) users[index] = user;
        }

        public static void Delete(int id)
        {
            var user = GetById(id);
            if (user != null) users.Remove(user);
        }
    }
}


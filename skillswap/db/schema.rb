ActiveRecord::Schema[7.1].define(version: 2026_12_06_000001) do
  create_table "users", force: :cascade do |t|
    t.string "name", null: false
    t.string "email", null: false
    t.string "role", default: "member", null: false
    t.timestamps
  end

  create_table "skills", force: :cascade do |t|
    t.string "title", null: false
    t.string "category", null: false
    t.text "description"
    t.integer "user_id", null: false
    t.timestamps
    t.index ["user_id"], name: "index_skills_on_user_id"
  end

  create_table "sessions", force: :cascade do |t|
    t.integer "skill_id", null: false
    t.integer "requester_id", null: false
    t.datetime "scheduled_at", null: false
    t.string "status", default: "pending", null: false
    t.timestamps
    t.index ["requester_id"], name: "index_sessions_on_requester_id"
    t.index ["skill_id"], name: "index_sessions_on_skill_id"
  end

  add_foreign_key "skills", "users"
  add_foreign_key "sessions", "skills"
  add_foreign_key "sessions", "users", column: "requester_id"
end
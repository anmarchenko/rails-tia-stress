# frozen_string_literal: true

module WorkloadPaths
  class Path4274
    INDEX = 4274
    MODEL_OFFSETS = [168, 163, 30, 193, 187, 44, 73, 69, 194, 99].freeze
    SALT = 13462

    def self.call(records_by_model, seed)
      score = MODEL_OFFSETS.sum do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.sequence + record.name.length + record.category.length
      end
      score + (seed * INDEX + SALT) % 997
    end

  end
end

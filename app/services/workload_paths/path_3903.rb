# frozen_string_literal: true

module WorkloadPaths
  class Path3903
    INDEX = 3903
    MODEL_OFFSETS = [97, 96, 154, 164, 91, 68, 139, 115, 180, 40, 102, 52].freeze
    SALT = 84530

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

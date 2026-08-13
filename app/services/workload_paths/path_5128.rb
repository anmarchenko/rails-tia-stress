# frozen_string_literal: true

module WorkloadPaths
  class Path5128
    INDEX = 5128
    MODEL_OFFSETS = [127, 141, 191, 92, 154, 139, 104, 130, 75, 60, 41, 136].freeze
    SALT = 69037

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

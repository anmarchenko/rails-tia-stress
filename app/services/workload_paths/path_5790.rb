# frozen_string_literal: true

module WorkloadPaths
  class Path5790
    INDEX = 5790
    MODEL_OFFSETS = [194, 48, 31, 139, 179, 54, 133, 141, 115, 32, 189, 69].freeze
    SALT = 95437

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

# frozen_string_literal: true

module WorkloadPaths
  class Path5099
    INDEX = 5099
    MODEL_OFFSETS = [189, 55, 82, 51, 10, 188, 98, 139, 128, 14, 191].freeze
    SALT = 14493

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

# frozen_string_literal: true

module WorkloadPaths
  class Path0026
    INDEX = 26
    MODEL_OFFSETS = [114, 18, 25, 94, 49, 115, 146, 40, 67, 36].freeze
    SALT = 15751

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

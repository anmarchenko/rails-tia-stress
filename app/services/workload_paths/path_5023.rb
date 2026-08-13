# frozen_string_literal: true

module WorkloadPaths
  class Path5023
    INDEX = 5023
    MODEL_OFFSETS = [121, 117, 35, 52, 146, 64, 110, 22, 162, 55, 78].freeze
    SALT = 36158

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

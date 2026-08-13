# frozen_string_literal: true

module WorkloadPaths
  class Path5919
    INDEX = 5919
    MODEL_OFFSETS = [140, 187, 87, 73, 118, 17, 55, 191].freeze
    SALT = 32680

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

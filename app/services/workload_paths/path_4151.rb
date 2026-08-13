# frozen_string_literal: true

module WorkloadPaths
  class Path4151
    INDEX = 4151
    MODEL_OFFSETS = [11, 71, 60, 92, 77, 17, 150, 107, 99, 44].freeze
    SALT = 69670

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

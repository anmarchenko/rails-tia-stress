# frozen_string_literal: true

module WorkloadPaths
  class Path5558
    INDEX = 5558
    MODEL_OFFSETS = [18, 132, 157, 152, 57, 137, 36, 105].freeze
    SALT = 29846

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

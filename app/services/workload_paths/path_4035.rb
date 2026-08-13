# frozen_string_literal: true

module WorkloadPaths
  class Path4035
    INDEX = 4035
    MODEL_OFFSETS = [186, 143, 159, 34, 199, 121, 91].freeze
    SALT = 87403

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

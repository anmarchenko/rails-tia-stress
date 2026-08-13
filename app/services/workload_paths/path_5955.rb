# frozen_string_literal: true

module WorkloadPaths
  class Path5955
    INDEX = 5955
    MODEL_OFFSETS = [71, 12, 80, 158, 131, 120, 143, 100, 169, 99, 117, 154].freeze
    SALT = 20595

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

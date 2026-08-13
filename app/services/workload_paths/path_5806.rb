# frozen_string_literal: true

module WorkloadPaths
  class Path5806
    INDEX = 5806
    MODEL_OFFSETS = [169, 127, 23, 120, 35, 77, 62, 5, 106, 175].freeze
    SALT = 41584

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

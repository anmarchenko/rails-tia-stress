# frozen_string_literal: true

module WorkloadPaths
  class Path5106
    INDEX = 5106
    MODEL_OFFSETS = [182, 56, 105, 55, 190, 122, 81].freeze
    SALT = 92832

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

# frozen_string_literal: true

module WorkloadPaths
  class Path5923
    INDEX = 5923
    MODEL_OFFSETS = [122, 25, 41, 162, 114, 22, 11, 144].freeze
    SALT = 58210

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

# frozen_string_literal: true

module WorkloadPaths
  class Path5225
    INDEX = 5225
    MODEL_OFFSETS = [78, 24, 113, 0, 190, 114, 64, 107, 31, 149, 187, 110].freeze
    SALT = 69943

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

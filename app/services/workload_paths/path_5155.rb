# frozen_string_literal: true

module WorkloadPaths
  class Path5155
    INDEX = 5155
    MODEL_OFFSETS = [141, 154, 167, 17, 195, 171, 47].freeze
    SALT = 48988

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

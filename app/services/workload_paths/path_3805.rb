# frozen_string_literal: true

module WorkloadPaths
  class Path3805
    INDEX = 3805
    MODEL_OFFSETS = [4, 159, 12, 145, 190, 130, 186].freeze
    SALT = 97641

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

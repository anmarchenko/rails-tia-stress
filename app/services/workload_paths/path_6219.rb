# frozen_string_literal: true

module WorkloadPaths
  class Path6219
    INDEX = 6219
    MODEL_OFFSETS = [146, 31, 32, 98, 77, 18].freeze
    SALT = 40763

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

# frozen_string_literal: true

module WorkloadPaths
  class Path5383
    INDEX = 5383
    MODEL_OFFSETS = [162, 13, 129, 50, 29, 182, 105].freeze
    SALT = 74313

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

# frozen_string_literal: true

module WorkloadPaths
  class Path3449
    INDEX = 3449
    MODEL_OFFSETS = [55, 99, 153, 28, 31, 9, 138, 103, 88, 48, 108, 6].freeze
    SALT = 65106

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

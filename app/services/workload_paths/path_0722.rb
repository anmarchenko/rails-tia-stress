# frozen_string_literal: true

module WorkloadPaths
  class Path0722
    INDEX = 722
    MODEL_OFFSETS = [48, 173, 73, 82, 121, 96, 99, 105, 76, 10].freeze
    SALT = 77452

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

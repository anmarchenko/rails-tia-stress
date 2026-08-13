# frozen_string_literal: true

module WorkloadPaths
  class Path0814
    INDEX = 814
    MODEL_OFFSETS = [115, 29, 138, 40, 26, 98, 28, 13, 129].freeze
    SALT = 70648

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

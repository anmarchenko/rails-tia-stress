# frozen_string_literal: true

module WorkloadPaths
  class Path3512
    INDEX = 3512
    MODEL_OFFSETS = [187, 105, 37, 190, 52, 62, 124, 111].freeze
    SALT = 72472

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

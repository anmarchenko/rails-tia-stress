# frozen_string_literal: true

module WorkloadPaths
  class Path3906
    INDEX = 3906
    MODEL_OFFSETS = [126, 102, 125, 19, 131, 93, 35, 98, 132, 130, 105].freeze
    SALT = 89750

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

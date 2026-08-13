# frozen_string_literal: true

module WorkloadPaths
  class Path6700
    INDEX = 6700
    MODEL_OFFSETS = [59, 88, 106, 83, 58, 182, 115, 124, 2, 99].freeze
    SALT = 29316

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

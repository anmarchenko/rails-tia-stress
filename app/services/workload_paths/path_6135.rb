# frozen_string_literal: true

module WorkloadPaths
  class Path6135
    INDEX = 6135
    MODEL_OFFSETS = [134, 38, 128, 73, 113, 94, 108, 125].freeze
    SALT = 63698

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

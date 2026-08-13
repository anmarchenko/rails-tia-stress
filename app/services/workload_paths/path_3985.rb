# frozen_string_literal: true

module WorkloadPaths
  class Path3985
    INDEX = 3985
    MODEL_OFFSETS = [178, 172, 138, 144, 41, 50, 98, 184, 62, 93, 57, 141].freeze
    SALT = 73893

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

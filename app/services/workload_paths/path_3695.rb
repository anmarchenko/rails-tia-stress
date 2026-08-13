# frozen_string_literal: true

module WorkloadPaths
  class Path3695
    INDEX = 3695
    MODEL_OFFSETS = [43, 172, 4, 15, 176, 145, 94, 54, 63, 1].freeze
    SALT = 66187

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

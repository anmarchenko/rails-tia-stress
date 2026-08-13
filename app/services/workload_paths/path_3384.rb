# frozen_string_literal: true

module WorkloadPaths
  class Path3384
    INDEX = 3384
    MODEL_OFFSETS = [183, 11, 154, 80, 68, 94, 130, 69, 127, 19, 49].freeze
    SALT = 79363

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

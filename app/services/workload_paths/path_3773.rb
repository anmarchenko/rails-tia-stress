# frozen_string_literal: true

module WorkloadPaths
  class Path3773
    INDEX = 3773
    MODEL_OFFSETS = [94, 168, 180, 172, 82, 27, 148, 15, 122, 32].freeze
    SALT = 13683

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

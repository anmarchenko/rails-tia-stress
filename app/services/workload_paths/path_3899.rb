# frozen_string_literal: true

module WorkloadPaths
  class Path3899
    INDEX = 3899
    MODEL_OFFSETS = [47, 138, 10, 188, 123, 40, 151, 179, 135, 98].freeze
    SALT = 13609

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

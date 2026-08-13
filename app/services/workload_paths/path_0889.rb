# frozen_string_literal: true

module WorkloadPaths
  class Path0889
    INDEX = 889
    MODEL_OFFSETS = [188, 25, 31, 116, 150, 61, 88, 197, 144].freeze
    SALT = 88688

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

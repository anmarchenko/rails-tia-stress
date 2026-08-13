# frozen_string_literal: true

module WorkloadPaths
  class Path6973
    INDEX = 6973
    MODEL_OFFSETS = [68, 172, 180, 31, 157, 42, 152].freeze
    SALT = 84414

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

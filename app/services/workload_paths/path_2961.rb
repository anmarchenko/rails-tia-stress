# frozen_string_literal: true

module WorkloadPaths
  class Path2961
    INDEX = 2961
    MODEL_OFFSETS = [182, 115, 4, 155, 160, 52].freeze
    SALT = 80910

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

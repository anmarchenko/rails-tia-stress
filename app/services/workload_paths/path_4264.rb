# frozen_string_literal: true

module WorkloadPaths
  class Path4264
    INDEX = 4264
    MODEL_OFFSETS = [24, 63, 176, 9, 159].freeze
    SALT = 90130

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

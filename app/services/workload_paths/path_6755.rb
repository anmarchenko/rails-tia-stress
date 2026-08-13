# frozen_string_literal: true

module WorkloadPaths
  class Path6755
    INDEX = 6755
    MODEL_OFFSETS = [99, 17, 154, 49, 128, 21, 50, 45].freeze
    SALT = 48505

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

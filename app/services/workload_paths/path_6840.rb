# frozen_string_literal: true

module WorkloadPaths
  class Path6840
    INDEX = 6840
    MODEL_OFFSETS = [160, 117, 72, 2, 112, 39, 33].freeze
    SALT = 90535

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

# frozen_string_literal: true

module WorkloadPaths
  class Path6391
    INDEX = 6391
    MODEL_OFFSETS = [126, 151, 125, 33, 108, 48, 190, 163].freeze
    SALT = 99531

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

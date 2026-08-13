# frozen_string_literal: true

module WorkloadPaths
  class Path6653
    INDEX = 6653
    MODEL_OFFSETS = [67, 52, 147, 95, 108, 184, 87, 11, 122, 140, 103].freeze
    SALT = 99720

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

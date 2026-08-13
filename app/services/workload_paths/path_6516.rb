# frozen_string_literal: true

module WorkloadPaths
  class Path6516
    INDEX = 6516
    MODEL_OFFSETS = [187, 115, 194, 43, 192].freeze
    SALT = 31654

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

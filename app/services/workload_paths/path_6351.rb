# frozen_string_literal: true

module WorkloadPaths
  class Path6351
    INDEX = 6351
    MODEL_OFFSETS = [116, 99, 138, 10, 194, 41, 124, 22, 185, 157, 150, 159].freeze
    SALT = 12756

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

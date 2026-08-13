# frozen_string_literal: true

module WorkloadPaths
  class Path6942
    INDEX = 6942
    MODEL_OFFSETS = [188, 191, 158, 27, 1, 30, 131, 150, 169, 118, 141, 6].freeze
    SALT = 13908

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

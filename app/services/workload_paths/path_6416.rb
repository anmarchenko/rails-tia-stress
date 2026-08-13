# frozen_string_literal: true

module WorkloadPaths
  class Path6416
    INDEX = 6416
    MODEL_OFFSETS = [168, 64, 177, 109, 30, 43, 107, 103, 15, 138].freeze
    SALT = 58658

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

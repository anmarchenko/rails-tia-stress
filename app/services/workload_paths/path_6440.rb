# frozen_string_literal: true

module WorkloadPaths
  class Path6440
    INDEX = 6440
    MODEL_OFFSETS = [35, 39, 31, 10, 127, 168, 143].freeze
    SALT = 36379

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

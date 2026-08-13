# frozen_string_literal: true

module WorkloadPaths
  class Path6796
    INDEX = 6796
    MODEL_OFFSETS = [195, 165, 15, 171, 153, 9, 148, 168, 60, 166, 69].freeze
    SALT = 21693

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

# frozen_string_literal: true

module WorkloadPaths
  class Path6626
    INDEX = 6626
    MODEL_OFFSETS = [25, 104, 11, 196, 174, 33, 175, 180, 112, 127, 195].freeze
    SALT = 97487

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

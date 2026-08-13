# frozen_string_literal: true

module WorkloadPaths
  class Path6373
    INDEX = 6373
    MODEL_OFFSETS = [82, 172, 65, 180, 107, 171, 112, 26].freeze
    SALT = 22495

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

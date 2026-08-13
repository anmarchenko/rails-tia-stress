# frozen_string_literal: true

module WorkloadPaths
  class Path6522
    INDEX = 6522
    MODEL_OFFSETS = [156, 109, 25, 27, 93, 121, 127, 43].freeze
    SALT = 72452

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

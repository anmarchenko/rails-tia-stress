# frozen_string_literal: true

module WorkloadPaths
  class Path6011
    INDEX = 6011
    MODEL_OFFSETS = [5, 154, 112, 88, 65, 11, 135, 94, 10, 71].freeze
    SALT = 27465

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

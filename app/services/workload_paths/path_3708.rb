# frozen_string_literal: true

module WorkloadPaths
  class Path3708
    INDEX = 3708
    MODEL_OFFSETS = [175, 70, 75, 107, 22, 34, 161, 27, 48, 3, 152, 170].freeze
    SALT = 66408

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

# frozen_string_literal: true

module WorkloadPaths
  class Path6149
    INDEX = 6149
    MODEL_OFFSETS = [90, 63, 185, 105, 148, 4, 22, 54].freeze
    SALT = 95527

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
